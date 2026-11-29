import SceneKit
import UIKit

/// Soft HT SoftPrairieCloverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieCloverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWhwBlooms(on: root)
        addWhwStems(on: root)
        addWhwLeaves(on: root)
        addWhwBees(on: root)
        addWhwDew(on: root)
        addWhwGrass(on: root)
        addWhwButterfly(on: root)
        addWhwStone(on: root)
        addWhwSoil(on: root)
        addWhwCloth(on: root)
        addWhwBase(on: root)
        addWhwShadow(on: root)
        polishSoftPrairieCloverMossCrestMaterials(on: root)
    }

    private static func addWhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieCloverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWhwStems(on root: SCNNode) {
        if root.childNode(withName: "htWhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieCloverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieCloverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWhwBees(on root: SCNNode) {
        if root.childNode(withName: "htWhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieCloverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWhwDew(on root: SCNNode) {
        if root.childNode(withName: "htWhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieCloverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htWhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieCloverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieCloverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWhwStone(on root: SCNNode) {
        if root.childNode(withName: "htWhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieCloverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htWhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieCloverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htWhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieCloverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWhwBase(on root: SCNNode) {
        if root.childNode(withName: "htWhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieCloverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htWhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieCloverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieCloverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
