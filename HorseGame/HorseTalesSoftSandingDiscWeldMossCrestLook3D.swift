import SceneKit
import UIKit

/// Soft HT SoftSandingDiscWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandingDiscWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKRBlooms(on: root)
        addEKRStems(on: root)
        addEKRLeaves(on: root)
        addEKRBees(on: root)
        addEKRDew(on: root)
        addEKRGrass(on: root)
        addEKRButterfly(on: root)
        addEKRStone(on: root)
        addEKRSoil(on: root)
        addEKRCloth(on: root)
        addEKRBase(on: root)
        addEKRShadow(on: root)
        polishSoftSandingDiscWeldMossCrestMaterials(on: root)
    }

    private static func addEKRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandingDiscWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKRStems(on root: SCNNode) {
        if root.childNode(withName: "htEKRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandingDiscWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandingDiscWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKRBees(on root: SCNNode) {
        if root.childNode(withName: "htEKRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandingDiscWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKRDew(on root: SCNNode) {
        if root.childNode(withName: "htEKRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandingDiscWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandingDiscWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandingDiscWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKRStone(on root: SCNNode) {
        if root.childNode(withName: "htEKRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandingDiscWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandingDiscWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandingDiscWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKRBase(on root: SCNNode) {
        if root.childNode(withName: "htEKRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandingDiscWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandingDiscWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandingDiscWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
