import SceneKit
import UIKit

/// Soft HT SoftSunVisorBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunVisorBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKNBlooms(on: root)
        addFKNStems(on: root)
        addFKNLeaves(on: root)
        addFKNBees(on: root)
        addFKNDew(on: root)
        addFKNGrass(on: root)
        addFKNButterfly(on: root)
        addFKNStone(on: root)
        addFKNSoil(on: root)
        addFKNCloth(on: root)
        addFKNBase(on: root)
        addFKNShadow(on: root)
        polishSoftSunVisorBarnMossCrestMaterials(on: root)
    }

    private static func addFKNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunVisorBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKNStems(on root: SCNNode) {
        if root.childNode(withName: "htFKNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunVisorBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunVisorBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKNBees(on root: SCNNode) {
        if root.childNode(withName: "htFKNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunVisorBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKNDew(on root: SCNNode) {
        if root.childNode(withName: "htFKNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunVisorBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunVisorBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunVisorBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKNStone(on root: SCNNode) {
        if root.childNode(withName: "htFKNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunVisorBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSunVisorBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSunVisorBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKNBase(on root: SCNNode) {
        if root.childNode(withName: "htFKNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSunVisorBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSunVisorBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunVisorBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
