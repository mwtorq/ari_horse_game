import SceneKit
import UIKit

/// Soft HT SoftGoldfinchFeederMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoldfinchFeederMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSIBlooms(on: root)
        addDSIStems(on: root)
        addDSILeaves(on: root)
        addDSIBees(on: root)
        addDSIDew(on: root)
        addDSIGrass(on: root)
        addDSIButterfly(on: root)
        addDSIStone(on: root)
        addDSISoil(on: root)
        addDSICloth(on: root)
        addDSIBase(on: root)
        addDSIShadow(on: root)
        polishSoftGoldfinchFeederMossCrestMaterials(on: root)
    }

    private static func addDSIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoldfinchFeederMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSIStems(on root: SCNNode) {
        if root.childNode(withName: "htDSIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoldfinchFeederMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoldfinchFeederMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSIBees(on root: SCNNode) {
        if root.childNode(withName: "htDSIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoldfinchFeederMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSIDew(on root: SCNNode) {
        if root.childNode(withName: "htDSIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoldfinchFeederMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoldfinchFeederMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoldfinchFeederMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSIStone(on root: SCNNode) {
        if root.childNode(withName: "htDSIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoldfinchFeederMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSISoil(on root: SCNNode) {
        if root.childNode(withName: "htDSISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGoldfinchFeederMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSICloth(on root: SCNNode) {
        if root.childNode(withName: "htDSICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGoldfinchFeederMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSIBase(on root: SCNNode) {
        if root.childNode(withName: "htDSIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGoldfinchFeederMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGoldfinchFeederMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoldfinchFeederMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
