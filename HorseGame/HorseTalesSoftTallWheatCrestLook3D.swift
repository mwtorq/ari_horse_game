import SceneKit
import UIKit

/// Soft HT SoftTallWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTallWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTwcBlooms(on: root)
        addTwcStems(on: root)
        addTwcLeaves(on: root)
        addTwcBees(on: root)
        addTwcDew(on: root)
        addTwcGrass(on: root)
        addTwcButterfly(on: root)
        addTwcStone(on: root)
        addTwcSoil(on: root)
        addTwcCloth(on: root)
        addTwcBase(on: root)
        addTwcShadow(on: root)
        polishSoftTallWheatCrestMaterials(on: root)
    }

    private static func addTwcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTwcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTallWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwcStems(on root: SCNNode) {
        if root.childNode(withName: "htTwcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTallWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTwcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTwcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTallWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTwcBees(on root: SCNNode) {
        if root.childNode(withName: "htTwcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTallWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwcDew(on root: SCNNode) {
        if root.childNode(withName: "htTwcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTallWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTwcGrass(on root: SCNNode) {
        if root.childNode(withName: "htTwcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTallWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTwcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTwcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTallWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwcStone(on root: SCNNode) {
        if root.childNode(withName: "htTwcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTallWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTwcSoil(on root: SCNNode) {
        if root.childNode(withName: "htTwcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTallWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwcCloth(on root: SCNNode) {
        if root.childNode(withName: "htTwcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTallWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwcBase(on root: SCNNode) {
        if root.childNode(withName: "htTwcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTallWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwcShadow(on root: SCNNode) {
        if root.childNode(withName: "htTwcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTallWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTallWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
