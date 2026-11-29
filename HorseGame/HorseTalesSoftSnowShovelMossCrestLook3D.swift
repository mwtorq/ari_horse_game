import SceneKit
import UIKit

/// Soft HT SoftSnowShovelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnowShovelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLOBlooms(on: root)
        addDLOStems(on: root)
        addDLOLeaves(on: root)
        addDLOBees(on: root)
        addDLODew(on: root)
        addDLOGrass(on: root)
        addDLOButterfly(on: root)
        addDLOStone(on: root)
        addDLOSoil(on: root)
        addDLOCloth(on: root)
        addDLOBase(on: root)
        addDLOShadow(on: root)
        polishSoftSnowShovelMossCrestMaterials(on: root)
    }

    private static func addDLOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnowShovelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLOStems(on root: SCNNode) {
        if root.childNode(withName: "htDLOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnowShovelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnowShovelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLOBees(on root: SCNNode) {
        if root.childNode(withName: "htDLOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnowShovelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLODew(on root: SCNNode) {
        if root.childNode(withName: "htDLODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnowShovelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnowShovelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnowShovelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLOStone(on root: SCNNode) {
        if root.childNode(withName: "htDLOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnowShovelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnowShovelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnowShovelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLOBase(on root: SCNNode) {
        if root.childNode(withName: "htDLOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnowShovelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnowShovelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnowShovelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
