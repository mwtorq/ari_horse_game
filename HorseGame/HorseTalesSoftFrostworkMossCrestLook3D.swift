import SceneKit
import UIKit

/// Soft HT SoftFrostworkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrostworkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMgzBlooms(on: root)
        addMgzStems(on: root)
        addMgzLeaves(on: root)
        addMgzBees(on: root)
        addMgzDew(on: root)
        addMgzGrass(on: root)
        addMgzButterfly(on: root)
        addMgzStone(on: root)
        addMgzSoil(on: root)
        addMgzCloth(on: root)
        addMgzBase(on: root)
        addMgzShadow(on: root)
        polishSoftFrostworkMossCrestMaterials(on: root)
    }

    private static func addMgzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMgzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrostworkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgzStems(on root: SCNNode) {
        if root.childNode(withName: "htMgzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrostworkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMgzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMgzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrostworkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMgzBees(on root: SCNNode) {
        if root.childNode(withName: "htMgzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrostworkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgzDew(on root: SCNNode) {
        if root.childNode(withName: "htMgzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrostworkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMgzGrass(on root: SCNNode) {
        if root.childNode(withName: "htMgzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrostworkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMgzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMgzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrostworkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgzStone(on root: SCNNode) {
        if root.childNode(withName: "htMgzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrostworkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMgzSoil(on root: SCNNode) {
        if root.childNode(withName: "htMgzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrostworkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgzCloth(on root: SCNNode) {
        if root.childNode(withName: "htMgzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrostworkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgzBase(on root: SCNNode) {
        if root.childNode(withName: "htMgzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrostworkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgzShadow(on root: SCNNode) {
        if root.childNode(withName: "htMgzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgzShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrostworkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrostworkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
