import SceneKit
import UIKit

/// Soft HT SoftCrestWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVOBlooms(on: root)
        addJVOStems(on: root)
        addJVOLeaves(on: root)
        addJVOBees(on: root)
        addJVODew(on: root)
        addJVOGrass(on: root)
        addJVOButterfly(on: root)
        addJVOStone(on: root)
        addJVOSoil(on: root)
        addJVOCloth(on: root)
        addJVOBase(on: root)
        addJVOShadow(on: root)
        polishSoftCrestWashBarnMossCrestMaterials(on: root)
    }

    private static func addJVOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVOStems(on root: SCNNode) {
        if root.childNode(withName: "htJVOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVOBees(on root: SCNNode) {
        if root.childNode(withName: "htJVOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVODew(on root: SCNNode) {
        if root.childNode(withName: "htJVODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVOStone(on root: SCNNode) {
        if root.childNode(withName: "htJVOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVOBase(on root: SCNNode) {
        if root.childNode(withName: "htJVOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
