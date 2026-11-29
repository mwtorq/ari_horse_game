import SceneKit
import UIKit

/// Soft HT SoftMilletRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilletRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEABlooms(on: root)
        addAEAStems(on: root)
        addAEALeaves(on: root)
        addAEABees(on: root)
        addAEADew(on: root)
        addAEAGrass(on: root)
        addAEAButterfly(on: root)
        addAEAStone(on: root)
        addAEASoil(on: root)
        addAEACloth(on: root)
        addAEABase(on: root)
        addAEAShadow(on: root)
        polishSoftMilletRowMossCrestMaterials(on: root)
    }

    private static func addAEABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilletRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEAStems(on root: SCNNode) {
        if root.childNode(withName: "htAEAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilletRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilletRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEABees(on root: SCNNode) {
        if root.childNode(withName: "htAEABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilletRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEADew(on root: SCNNode) {
        if root.childNode(withName: "htAEADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilletRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilletRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilletRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEAStone(on root: SCNNode) {
        if root.childNode(withName: "htAEAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilletRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEASoil(on root: SCNNode) {
        if root.childNode(withName: "htAEASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilletRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEACloth(on root: SCNNode) {
        if root.childNode(withName: "htAEACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilletRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEABase(on root: SCNNode) {
        if root.childNode(withName: "htAEABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilletRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilletRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilletRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
