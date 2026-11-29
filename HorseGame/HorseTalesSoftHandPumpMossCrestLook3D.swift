import SceneKit
import UIKit

/// Soft HT SoftHandPumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHandPumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQqeBlooms(on: root)
        addQqeStems(on: root)
        addQqeLeaves(on: root)
        addQqeBees(on: root)
        addQqeDew(on: root)
        addQqeGrass(on: root)
        addQqeButterfly(on: root)
        addQqeStone(on: root)
        addQqeSoil(on: root)
        addQqeCloth(on: root)
        addQqeBase(on: root)
        addQqeShadow(on: root)
        polishSoftHandPumpMossCrestMaterials(on: root)
    }

    private static func addQqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHandPumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQqeStems(on root: SCNNode) {
        if root.childNode(withName: "htQqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHandPumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHandPumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQqeBees(on root: SCNNode) {
        if root.childNode(withName: "htQqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHandPumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQqeDew(on root: SCNNode) {
        if root.childNode(withName: "htQqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHandPumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htQqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHandPumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHandPumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQqeStone(on root: SCNNode) {
        if root.childNode(withName: "htQqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHandPumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htQqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandPumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htQqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandPumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQqeBase(on root: SCNNode) {
        if root.childNode(withName: "htQqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandPumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htQqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQqeShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandPumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHandPumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
