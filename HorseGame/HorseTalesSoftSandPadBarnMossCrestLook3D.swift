import SceneKit
import UIKit

/// Soft HT SoftSandPadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandPadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYVBlooms(on: root)
        addFYVStems(on: root)
        addFYVLeaves(on: root)
        addFYVBees(on: root)
        addFYVDew(on: root)
        addFYVGrass(on: root)
        addFYVButterfly(on: root)
        addFYVStone(on: root)
        addFYVSoil(on: root)
        addFYVCloth(on: root)
        addFYVBase(on: root)
        addFYVShadow(on: root)
        polishSoftSandPadBarnMossCrestMaterials(on: root)
    }

    private static func addFYVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandPadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYVStems(on root: SCNNode) {
        if root.childNode(withName: "htFYVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandPadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandPadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYVBees(on root: SCNNode) {
        if root.childNode(withName: "htFYVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandPadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYVDew(on root: SCNNode) {
        if root.childNode(withName: "htFYVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandPadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandPadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandPadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYVStone(on root: SCNNode) {
        if root.childNode(withName: "htFYVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandPadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandPadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandPadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYVBase(on root: SCNNode) {
        if root.childNode(withName: "htFYVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandPadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandPadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandPadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
