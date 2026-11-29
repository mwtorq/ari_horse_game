import SceneKit
import UIKit

/// Soft HT SoftStudHoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStudHoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFIBlooms(on: root)
        addCFIStems(on: root)
        addCFILeaves(on: root)
        addCFIBees(on: root)
        addCFIDew(on: root)
        addCFIGrass(on: root)
        addCFIButterfly(on: root)
        addCFIStone(on: root)
        addCFISoil(on: root)
        addCFICloth(on: root)
        addCFIBase(on: root)
        addCFIShadow(on: root)
        polishSoftStudHoleMossCrestMaterials(on: root)
    }

    private static func addCFIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStudHoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFIStems(on root: SCNNode) {
        if root.childNode(withName: "htCFIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStudHoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStudHoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFIBees(on root: SCNNode) {
        if root.childNode(withName: "htCFIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStudHoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFIDew(on root: SCNNode) {
        if root.childNode(withName: "htCFIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStudHoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStudHoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStudHoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFIStone(on root: SCNNode) {
        if root.childNode(withName: "htCFIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStudHoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFISoil(on root: SCNNode) {
        if root.childNode(withName: "htCFISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStudHoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFICloth(on root: SCNNode) {
        if root.childNode(withName: "htCFICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStudHoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFIBase(on root: SCNNode) {
        if root.childNode(withName: "htCFIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStudHoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStudHoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStudHoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
