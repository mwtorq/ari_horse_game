import SceneKit
import UIKit

/// Soft HT SoftWreathPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFYBlooms(on: root)
        addJFYStems(on: root)
        addJFYLeaves(on: root)
        addJFYBees(on: root)
        addJFYDew(on: root)
        addJFYGrass(on: root)
        addJFYButterfly(on: root)
        addJFYStone(on: root)
        addJFYSoil(on: root)
        addJFYCloth(on: root)
        addJFYBase(on: root)
        addJFYShadow(on: root)
        polishSoftWreathPinBarnMossCrestMaterials(on: root)
    }

    private static func addJFYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFYStems(on root: SCNNode) {
        if root.childNode(withName: "htJFYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFYBees(on root: SCNNode) {
        if root.childNode(withName: "htJFYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFYDew(on root: SCNNode) {
        if root.childNode(withName: "htJFYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFYStone(on root: SCNNode) {
        if root.childNode(withName: "htJFYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFYBase(on root: SCNNode) {
        if root.childNode(withName: "htJFYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
