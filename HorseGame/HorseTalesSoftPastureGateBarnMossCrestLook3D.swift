import SceneKit
import UIKit

/// Soft HT SoftPastureGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWQBlooms(on: root)
        addFWQStems(on: root)
        addFWQLeaves(on: root)
        addFWQBees(on: root)
        addFWQDew(on: root)
        addFWQGrass(on: root)
        addFWQButterfly(on: root)
        addFWQStone(on: root)
        addFWQSoil(on: root)
        addFWQCloth(on: root)
        addFWQBase(on: root)
        addFWQShadow(on: root)
        polishSoftPastureGateBarnMossCrestMaterials(on: root)
    }

    private static func addFWQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWQStems(on root: SCNNode) {
        if root.childNode(withName: "htFWQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWQBees(on root: SCNNode) {
        if root.childNode(withName: "htFWQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWQDew(on root: SCNNode) {
        if root.childNode(withName: "htFWQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWQStone(on root: SCNNode) {
        if root.childNode(withName: "htFWQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWQBase(on root: SCNNode) {
        if root.childNode(withName: "htFWQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
