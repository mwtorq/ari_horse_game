import SceneKit
import UIKit

/// Soft HT SoftVetKitClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMLBlooms(on: root)
        addHMLStems(on: root)
        addHMLLeaves(on: root)
        addHMLBees(on: root)
        addHMLDew(on: root)
        addHMLGrass(on: root)
        addHMLButterfly(on: root)
        addHMLStone(on: root)
        addHMLSoil(on: root)
        addHMLCloth(on: root)
        addHMLBase(on: root)
        addHMLShadow(on: root)
        polishSoftVetKitClockMossCrestMaterials(on: root)
    }

    private static func addHMLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMLStems(on root: SCNNode) {
        if root.childNode(withName: "htHMLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMLBees(on root: SCNNode) {
        if root.childNode(withName: "htHMLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMLDew(on root: SCNNode) {
        if root.childNode(withName: "htHMLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMLStone(on root: SCNNode) {
        if root.childNode(withName: "htHMLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMLBase(on root: SCNNode) {
        if root.childNode(withName: "htHMLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
