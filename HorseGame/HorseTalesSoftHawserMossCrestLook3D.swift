import SceneKit
import UIKit

/// Soft HT SoftHawserMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHawserMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMtqBlooms(on: root)
        addMtqStems(on: root)
        addMtqLeaves(on: root)
        addMtqBees(on: root)
        addMtqDew(on: root)
        addMtqGrass(on: root)
        addMtqButterfly(on: root)
        addMtqStone(on: root)
        addMtqSoil(on: root)
        addMtqCloth(on: root)
        addMtqBase(on: root)
        addMtqShadow(on: root)
        polishSoftHawserMossCrestMaterials(on: root)
    }

    private static func addMtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHawserMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtqStems(on root: SCNNode) {
        if root.childNode(withName: "htMtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHawserMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHawserMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMtqBees(on root: SCNNode) {
        if root.childNode(withName: "htMtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHawserMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtqDew(on root: SCNNode) {
        if root.childNode(withName: "htMtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHawserMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htMtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHawserMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHawserMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtqStone(on root: SCNNode) {
        if root.childNode(withName: "htMtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHawserMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htMtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawserMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htMtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawserMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtqBase(on root: SCNNode) {
        if root.childNode(withName: "htMtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawserMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htMtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawserMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHawserMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
