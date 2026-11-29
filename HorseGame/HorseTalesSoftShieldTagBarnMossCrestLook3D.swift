import SceneKit
import UIKit

/// Soft HT SoftShieldTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPCBlooms(on: root)
        addJPCStems(on: root)
        addJPCLeaves(on: root)
        addJPCBees(on: root)
        addJPCDew(on: root)
        addJPCGrass(on: root)
        addJPCButterfly(on: root)
        addJPCStone(on: root)
        addJPCSoil(on: root)
        addJPCCloth(on: root)
        addJPCBase(on: root)
        addJPCShadow(on: root)
        polishSoftShieldTagBarnMossCrestMaterials(on: root)
    }

    private static func addJPCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPCStems(on root: SCNNode) {
        if root.childNode(withName: "htJPCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPCBees(on root: SCNNode) {
        if root.childNode(withName: "htJPCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPCDew(on root: SCNNode) {
        if root.childNode(withName: "htJPCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPCStone(on root: SCNNode) {
        if root.childNode(withName: "htJPCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPCBase(on root: SCNNode) {
        if root.childNode(withName: "htJPCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
