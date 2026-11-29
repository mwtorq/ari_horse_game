import SceneKit
import UIKit

/// Soft HT SoftBitPelhamBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitPelhamBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYWBlooms(on: root)
        addHYWStems(on: root)
        addHYWLeaves(on: root)
        addHYWBees(on: root)
        addHYWDew(on: root)
        addHYWGrass(on: root)
        addHYWButterfly(on: root)
        addHYWStone(on: root)
        addHYWSoil(on: root)
        addHYWCloth(on: root)
        addHYWBase(on: root)
        addHYWShadow(on: root)
        polishSoftBitPelhamBarnMossCrestMaterials(on: root)
    }

    private static func addHYWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitPelhamBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYWStems(on root: SCNNode) {
        if root.childNode(withName: "htHYWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitPelhamBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitPelhamBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYWBees(on root: SCNNode) {
        if root.childNode(withName: "htHYWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitPelhamBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYWDew(on root: SCNNode) {
        if root.childNode(withName: "htHYWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitPelhamBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitPelhamBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitPelhamBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYWStone(on root: SCNNode) {
        if root.childNode(withName: "htHYWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitPelhamBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitPelhamBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitPelhamBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYWBase(on root: SCNNode) {
        if root.childNode(withName: "htHYWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitPelhamBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitPelhamBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitPelhamBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
