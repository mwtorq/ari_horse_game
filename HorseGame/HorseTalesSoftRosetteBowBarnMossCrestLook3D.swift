import SceneKit
import UIKit

/// Soft HT SoftRosetteBowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteBowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISFBlooms(on: root)
        addISFStems(on: root)
        addISFLeaves(on: root)
        addISFBees(on: root)
        addISFDew(on: root)
        addISFGrass(on: root)
        addISFButterfly(on: root)
        addISFStone(on: root)
        addISFSoil(on: root)
        addISFCloth(on: root)
        addISFBase(on: root)
        addISFShadow(on: root)
        polishSoftRosetteBowBarnMossCrestMaterials(on: root)
    }

    private static func addISFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteBowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISFStems(on root: SCNNode) {
        if root.childNode(withName: "htISFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteBowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteBowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISFBees(on root: SCNNode) {
        if root.childNode(withName: "htISFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteBowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISFDew(on root: SCNNode) {
        if root.childNode(withName: "htISFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteBowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISFGrass(on root: SCNNode) {
        if root.childNode(withName: "htISFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteBowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteBowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISFStone(on root: SCNNode) {
        if root.childNode(withName: "htISFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteBowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISFSoil(on root: SCNNode) {
        if root.childNode(withName: "htISFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteBowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISFCloth(on root: SCNNode) {
        if root.childNode(withName: "htISFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteBowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISFBase(on root: SCNNode) {
        if root.childNode(withName: "htISFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteBowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISFShadow(on root: SCNNode) {
        if root.childNode(withName: "htISFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteBowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteBowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
