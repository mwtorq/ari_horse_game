import SceneKit
import UIKit

/// Soft HT SoftBonesetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBonesetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addShwBlooms(on: root)
        addShwStems(on: root)
        addShwLeaves(on: root)
        addShwBees(on: root)
        addShwDew(on: root)
        addShwGrass(on: root)
        addShwButterfly(on: root)
        addShwStone(on: root)
        addShwSoil(on: root)
        addShwCloth(on: root)
        addShwBase(on: root)
        addShwShadow(on: root)
        polishSoftBonesetMossCrestMaterials(on: root)
    }

    private static func addShwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBonesetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShwStems(on root: SCNNode) {
        if root.childNode(withName: "htShwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBonesetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBonesetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShwBees(on root: SCNNode) {
        if root.childNode(withName: "htShwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBonesetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShwDew(on root: SCNNode) {
        if root.childNode(withName: "htShwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBonesetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShwGrass(on root: SCNNode) {
        if root.childNode(withName: "htShwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBonesetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBonesetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShwStone(on root: SCNNode) {
        if root.childNode(withName: "htShwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBonesetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShwSoil(on root: SCNNode) {
        if root.childNode(withName: "htShwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBonesetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShwCloth(on root: SCNNode) {
        if root.childNode(withName: "htShwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBonesetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShwBase(on root: SCNNode) {
        if root.childNode(withName: "htShwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBonesetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShwShadow(on root: SCNNode) {
        if root.childNode(withName: "htShwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBonesetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBonesetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
