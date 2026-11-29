import SceneKit
import UIKit

/// Soft HT SoftVetrolinLinimentMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetrolinLinimentMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCZBlooms(on: root)
        addFCZStems(on: root)
        addFCZLeaves(on: root)
        addFCZBees(on: root)
        addFCZDew(on: root)
        addFCZGrass(on: root)
        addFCZButterfly(on: root)
        addFCZStone(on: root)
        addFCZSoil(on: root)
        addFCZCloth(on: root)
        addFCZBase(on: root)
        addFCZShadow(on: root)
        polishSoftVetrolinLinimentMossCrestMaterials(on: root)
    }

    private static func addFCZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetrolinLinimentMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCZStems(on root: SCNNode) {
        if root.childNode(withName: "htFCZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetrolinLinimentMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetrolinLinimentMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCZBees(on root: SCNNode) {
        if root.childNode(withName: "htFCZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetrolinLinimentMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCZDew(on root: SCNNode) {
        if root.childNode(withName: "htFCZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetrolinLinimentMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetrolinLinimentMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetrolinLinimentMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCZStone(on root: SCNNode) {
        if root.childNode(withName: "htFCZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetrolinLinimentMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetrolinLinimentMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetrolinLinimentMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCZBase(on root: SCNNode) {
        if root.childNode(withName: "htFCZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetrolinLinimentMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetrolinLinimentMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetrolinLinimentMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
