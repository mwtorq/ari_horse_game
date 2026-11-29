import SceneKit
import UIKit

/// Soft HT SoftCoreWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYABlooms(on: root)
        addJYAStems(on: root)
        addJYALeaves(on: root)
        addJYABees(on: root)
        addJYADew(on: root)
        addJYAGrass(on: root)
        addJYAButterfly(on: root)
        addJYAStone(on: root)
        addJYASoil(on: root)
        addJYACloth(on: root)
        addJYABase(on: root)
        addJYAShadow(on: root)
        polishSoftCoreWashBarnMossCrestMaterials(on: root)
    }

    private static func addJYABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYAStems(on root: SCNNode) {
        if root.childNode(withName: "htJYAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYABees(on root: SCNNode) {
        if root.childNode(withName: "htJYABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYADew(on root: SCNNode) {
        if root.childNode(withName: "htJYADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYAStone(on root: SCNNode) {
        if root.childNode(withName: "htJYAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYASoil(on root: SCNNode) {
        if root.childNode(withName: "htJYASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYACloth(on root: SCNNode) {
        if root.childNode(withName: "htJYACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYABase(on root: SCNNode) {
        if root.childNode(withName: "htJYABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
