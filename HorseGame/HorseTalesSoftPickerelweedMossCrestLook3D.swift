import SceneKit
import UIKit

/// Soft HT SoftPickerelweedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPickerelweedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMbjBlooms(on: root)
        addMbjStems(on: root)
        addMbjLeaves(on: root)
        addMbjBees(on: root)
        addMbjDew(on: root)
        addMbjGrass(on: root)
        addMbjButterfly(on: root)
        addMbjStone(on: root)
        addMbjSoil(on: root)
        addMbjCloth(on: root)
        addMbjBase(on: root)
        addMbjShadow(on: root)
        polishSoftPickerelweedMossCrestMaterials(on: root)
    }

    private static func addMbjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMbjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPickerelweedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbjStems(on root: SCNNode) {
        if root.childNode(withName: "htMbjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPickerelweedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMbjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPickerelweedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMbjBees(on root: SCNNode) {
        if root.childNode(withName: "htMbjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPickerelweedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbjDew(on root: SCNNode) {
        if root.childNode(withName: "htMbjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPickerelweedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMbjGrass(on root: SCNNode) {
        if root.childNode(withName: "htMbjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPickerelweedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMbjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMbjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPickerelweedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbjStone(on root: SCNNode) {
        if root.childNode(withName: "htMbjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPickerelweedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbjSoil(on root: SCNNode) {
        if root.childNode(withName: "htMbjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPickerelweedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbjCloth(on root: SCNNode) {
        if root.childNode(withName: "htMbjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPickerelweedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbjBase(on root: SCNNode) {
        if root.childNode(withName: "htMbjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPickerelweedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbjShadow(on root: SCNNode) {
        if root.childNode(withName: "htMbjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPickerelweedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPickerelweedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
