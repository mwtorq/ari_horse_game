import SceneKit
import UIKit

/// Soft HT SoftTexasGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTexasGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXABlooms(on: root)
        addFXAStems(on: root)
        addFXALeaves(on: root)
        addFXABees(on: root)
        addFXADew(on: root)
        addFXAGrass(on: root)
        addFXAButterfly(on: root)
        addFXAStone(on: root)
        addFXASoil(on: root)
        addFXACloth(on: root)
        addFXABase(on: root)
        addFXAShadow(on: root)
        polishSoftTexasGateBarnMossCrestMaterials(on: root)
    }

    private static func addFXABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTexasGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXAStems(on root: SCNNode) {
        if root.childNode(withName: "htFXAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTexasGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTexasGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXABees(on root: SCNNode) {
        if root.childNode(withName: "htFXABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTexasGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXADew(on root: SCNNode) {
        if root.childNode(withName: "htFXADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTexasGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTexasGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTexasGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXAStone(on root: SCNNode) {
        if root.childNode(withName: "htFXAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTexasGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXASoil(on root: SCNNode) {
        if root.childNode(withName: "htFXASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTexasGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXACloth(on root: SCNNode) {
        if root.childNode(withName: "htFXACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTexasGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXABase(on root: SCNNode) {
        if root.childNode(withName: "htFXABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTexasGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTexasGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTexasGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
