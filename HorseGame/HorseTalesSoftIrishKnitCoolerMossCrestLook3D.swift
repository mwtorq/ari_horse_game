import SceneKit
import UIKit

/// Soft HT SoftIrishKnitCoolerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIrishKnitCoolerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGVBlooms(on: root)
        addFGVStems(on: root)
        addFGVLeaves(on: root)
        addFGVBees(on: root)
        addFGVDew(on: root)
        addFGVGrass(on: root)
        addFGVButterfly(on: root)
        addFGVStone(on: root)
        addFGVSoil(on: root)
        addFGVCloth(on: root)
        addFGVBase(on: root)
        addFGVShadow(on: root)
        polishSoftIrishKnitCoolerMossCrestMaterials(on: root)
    }

    private static func addFGVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIrishKnitCoolerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGVStems(on root: SCNNode) {
        if root.childNode(withName: "htFGVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIrishKnitCoolerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIrishKnitCoolerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGVBees(on root: SCNNode) {
        if root.childNode(withName: "htFGVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIrishKnitCoolerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGVDew(on root: SCNNode) {
        if root.childNode(withName: "htFGVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIrishKnitCoolerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIrishKnitCoolerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIrishKnitCoolerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGVStone(on root: SCNNode) {
        if root.childNode(withName: "htFGVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIrishKnitCoolerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIrishKnitCoolerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIrishKnitCoolerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGVBase(on root: SCNNode) {
        if root.childNode(withName: "htFGVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIrishKnitCoolerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIrishKnitCoolerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIrishKnitCoolerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
