import SceneKit
import UIKit

/// Soft HT SoftShallotRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShallotRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHSBlooms(on: root)
        addAHSStems(on: root)
        addAHSLeaves(on: root)
        addAHSBees(on: root)
        addAHSDew(on: root)
        addAHSGrass(on: root)
        addAHSButterfly(on: root)
        addAHSStone(on: root)
        addAHSSoil(on: root)
        addAHSCloth(on: root)
        addAHSBase(on: root)
        addAHSShadow(on: root)
        polishSoftShallotRowMossCrestMaterials(on: root)
    }

    private static func addAHSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShallotRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHSStems(on root: SCNNode) {
        if root.childNode(withName: "htAHSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShallotRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShallotRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHSBees(on root: SCNNode) {
        if root.childNode(withName: "htAHSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShallotRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHSDew(on root: SCNNode) {
        if root.childNode(withName: "htAHSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShallotRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShallotRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShallotRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHSStone(on root: SCNNode) {
        if root.childNode(withName: "htAHSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShallotRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShallotRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShallotRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHSBase(on root: SCNNode) {
        if root.childNode(withName: "htAHSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShallotRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShallotRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShallotRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
