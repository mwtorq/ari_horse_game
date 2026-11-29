import SceneKit
import UIKit

/// Soft HT SoftCrossTieChainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieChainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCSBlooms(on: root)
        addHCSStems(on: root)
        addHCSLeaves(on: root)
        addHCSBees(on: root)
        addHCSDew(on: root)
        addHCSGrass(on: root)
        addHCSButterfly(on: root)
        addHCSStone(on: root)
        addHCSSoil(on: root)
        addHCSCloth(on: root)
        addHCSBase(on: root)
        addHCSShadow(on: root)
        polishSoftCrossTieChainMossCrestMaterials(on: root)
    }

    private static func addHCSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieChainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCSStems(on root: SCNNode) {
        if root.childNode(withName: "htHCSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieChainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieChainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCSBees(on root: SCNNode) {
        if root.childNode(withName: "htHCSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieChainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCSDew(on root: SCNNode) {
        if root.childNode(withName: "htHCSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieChainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieChainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieChainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCSStone(on root: SCNNode) {
        if root.childNode(withName: "htHCSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieChainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieChainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieChainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCSBase(on root: SCNNode) {
        if root.childNode(withName: "htHCSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieChainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieChainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieChainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
