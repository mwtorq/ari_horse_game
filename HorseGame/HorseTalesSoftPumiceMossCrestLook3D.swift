import SceneKit
import UIKit

/// Soft HT SoftPumiceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPumiceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDouBlooms(on: root)
        addDouStems(on: root)
        addDouLeaves(on: root)
        addDouBees(on: root)
        addDouDew(on: root)
        addDouGrass(on: root)
        addDouButterfly(on: root)
        addDouStone(on: root)
        addDouSoil(on: root)
        addDouCloth(on: root)
        addDouBase(on: root)
        addDouShadow(on: root)
        polishSoftPumiceMossCrestMaterials(on: root)
    }

    private static func addDouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPumiceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDouStems(on root: SCNNode) {
        if root.childNode(withName: "htDouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPumiceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPumiceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDouBees(on root: SCNNode) {
        if root.childNode(withName: "htDouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPumiceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDouDew(on root: SCNNode) {
        if root.childNode(withName: "htDouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPumiceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDouGrass(on root: SCNNode) {
        if root.childNode(withName: "htDouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPumiceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPumiceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDouStone(on root: SCNNode) {
        if root.childNode(withName: "htDouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPumiceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDouSoil(on root: SCNNode) {
        if root.childNode(withName: "htDouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumiceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDouCloth(on root: SCNNode) {
        if root.childNode(withName: "htDouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumiceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDouBase(on root: SCNNode) {
        if root.childNode(withName: "htDouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumiceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDouShadow(on root: SCNNode) {
        if root.childNode(withName: "htDouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDouShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumiceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPumiceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
