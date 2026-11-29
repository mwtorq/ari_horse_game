import SceneKit
import UIKit

/// Soft HT SoftFenceFlagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceFlagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWCBlooms(on: root)
        addGWCStems(on: root)
        addGWCLeaves(on: root)
        addGWCBees(on: root)
        addGWCDew(on: root)
        addGWCGrass(on: root)
        addGWCButterfly(on: root)
        addGWCStone(on: root)
        addGWCSoil(on: root)
        addGWCCloth(on: root)
        addGWCBase(on: root)
        addGWCShadow(on: root)
        polishSoftFenceFlagBarnMossCrestMaterials(on: root)
    }

    private static func addGWCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceFlagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWCStems(on root: SCNNode) {
        if root.childNode(withName: "htGWCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceFlagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceFlagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWCBees(on root: SCNNode) {
        if root.childNode(withName: "htGWCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceFlagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWCDew(on root: SCNNode) {
        if root.childNode(withName: "htGWCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceFlagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceFlagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceFlagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWCStone(on root: SCNNode) {
        if root.childNode(withName: "htGWCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceFlagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceFlagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceFlagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWCBase(on root: SCNNode) {
        if root.childNode(withName: "htGWCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceFlagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenceFlagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceFlagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
