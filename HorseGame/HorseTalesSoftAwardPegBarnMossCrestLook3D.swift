import SceneKit
import UIKit

/// Soft HT SoftAwardPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAMBlooms(on: root)
        addJAMStems(on: root)
        addJAMLeaves(on: root)
        addJAMBees(on: root)
        addJAMDew(on: root)
        addJAMGrass(on: root)
        addJAMButterfly(on: root)
        addJAMStone(on: root)
        addJAMSoil(on: root)
        addJAMCloth(on: root)
        addJAMBase(on: root)
        addJAMShadow(on: root)
        polishSoftAwardPegBarnMossCrestMaterials(on: root)
    }

    private static func addJAMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAMStems(on root: SCNNode) {
        if root.childNode(withName: "htJAMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAMBees(on root: SCNNode) {
        if root.childNode(withName: "htJAMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAMDew(on root: SCNNode) {
        if root.childNode(withName: "htJAMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAMStone(on root: SCNNode) {
        if root.childNode(withName: "htJAMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAMBase(on root: SCNNode) {
        if root.childNode(withName: "htJAMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAwardPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
