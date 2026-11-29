import SceneKit
import UIKit

/// Soft HT SoftNumberEightBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberEightBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINLBlooms(on: root)
        addINLStems(on: root)
        addINLLeaves(on: root)
        addINLBees(on: root)
        addINLDew(on: root)
        addINLGrass(on: root)
        addINLButterfly(on: root)
        addINLStone(on: root)
        addINLSoil(on: root)
        addINLCloth(on: root)
        addINLBase(on: root)
        addINLShadow(on: root)
        polishSoftNumberEightBarnMossCrestMaterials(on: root)
    }

    private static func addINLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberEightBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINLStems(on root: SCNNode) {
        if root.childNode(withName: "htINLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberEightBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberEightBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINLBees(on root: SCNNode) {
        if root.childNode(withName: "htINLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberEightBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINLDew(on root: SCNNode) {
        if root.childNode(withName: "htINLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberEightBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINLGrass(on root: SCNNode) {
        if root.childNode(withName: "htINLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberEightBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberEightBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINLStone(on root: SCNNode) {
        if root.childNode(withName: "htINLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberEightBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINLSoil(on root: SCNNode) {
        if root.childNode(withName: "htINLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberEightBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINLCloth(on root: SCNNode) {
        if root.childNode(withName: "htINLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberEightBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINLBase(on root: SCNNode) {
        if root.childNode(withName: "htINLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberEightBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINLShadow(on root: SCNNode) {
        if root.childNode(withName: "htINLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberEightBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberEightBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
