import SceneKit
import UIKit

/// Soft HT SoftOutGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOutGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOKBlooms(on: root)
        addFOKStems(on: root)
        addFOKLeaves(on: root)
        addFOKBees(on: root)
        addFOKDew(on: root)
        addFOKGrass(on: root)
        addFOKButterfly(on: root)
        addFOKStone(on: root)
        addFOKSoil(on: root)
        addFOKCloth(on: root)
        addFOKBase(on: root)
        addFOKShadow(on: root)
        polishSoftOutGateBarnMossCrestMaterials(on: root)
    }

    private static func addFOKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOutGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOKStems(on root: SCNNode) {
        if root.childNode(withName: "htFOKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOutGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOutGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOKBees(on root: SCNNode) {
        if root.childNode(withName: "htFOKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOutGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOKDew(on root: SCNNode) {
        if root.childNode(withName: "htFOKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOutGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOutGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOutGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOKStone(on root: SCNNode) {
        if root.childNode(withName: "htFOKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOutGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOutGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOutGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOKBase(on root: SCNNode) {
        if root.childNode(withName: "htFOKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOutGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOutGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOutGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
