import SceneKit
import UIKit

/// Soft HT SoftMungBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMungBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABOBlooms(on: root)
        addABOStems(on: root)
        addABOLeaves(on: root)
        addABOBees(on: root)
        addABODew(on: root)
        addABOGrass(on: root)
        addABOButterfly(on: root)
        addABOStone(on: root)
        addABOSoil(on: root)
        addABOCloth(on: root)
        addABOBase(on: root)
        addABOShadow(on: root)
        polishSoftMungBeanMossCrestMaterials(on: root)
    }

    private static func addABOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMungBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABOStems(on root: SCNNode) {
        if root.childNode(withName: "htABOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMungBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMungBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABOBees(on root: SCNNode) {
        if root.childNode(withName: "htABOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMungBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABODew(on root: SCNNode) {
        if root.childNode(withName: "htABODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMungBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABOGrass(on root: SCNNode) {
        if root.childNode(withName: "htABOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMungBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMungBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABOStone(on root: SCNNode) {
        if root.childNode(withName: "htABOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMungBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABOSoil(on root: SCNNode) {
        if root.childNode(withName: "htABOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMungBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABOCloth(on root: SCNNode) {
        if root.childNode(withName: "htABOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMungBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABOBase(on root: SCNNode) {
        if root.childNode(withName: "htABOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMungBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABOShadow(on root: SCNNode) {
        if root.childNode(withName: "htABOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMungBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMungBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
