import SceneKit
import UIKit

/// Soft HT SoftPapayaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPapayaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMMBlooms(on: root)
        addAMMStems(on: root)
        addAMMLeaves(on: root)
        addAMMBees(on: root)
        addAMMDew(on: root)
        addAMMGrass(on: root)
        addAMMButterfly(on: root)
        addAMMStone(on: root)
        addAMMSoil(on: root)
        addAMMCloth(on: root)
        addAMMBase(on: root)
        addAMMShadow(on: root)
        polishSoftPapayaRowMossCrestMaterials(on: root)
    }

    private static func addAMMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPapayaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMMStems(on root: SCNNode) {
        if root.childNode(withName: "htAMMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPapayaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPapayaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMMBees(on root: SCNNode) {
        if root.childNode(withName: "htAMMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPapayaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMMDew(on root: SCNNode) {
        if root.childNode(withName: "htAMMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPapayaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPapayaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPapayaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMMStone(on root: SCNNode) {
        if root.childNode(withName: "htAMMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPapayaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPapayaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPapayaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMMBase(on root: SCNNode) {
        if root.childNode(withName: "htAMMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPapayaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPapayaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPapayaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
