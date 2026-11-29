import SceneKit
import UIKit

/// Soft HT SoftTableSawBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTableSawBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDIBlooms(on: root)
        addDDIStems(on: root)
        addDDILeaves(on: root)
        addDDIBees(on: root)
        addDDIDew(on: root)
        addDDIGrass(on: root)
        addDDIButterfly(on: root)
        addDDIStone(on: root)
        addDDISoil(on: root)
        addDDICloth(on: root)
        addDDIBase(on: root)
        addDDIShadow(on: root)
        polishSoftTableSawBladeMossCrestMaterials(on: root)
    }

    private static func addDDIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTableSawBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDIStems(on root: SCNNode) {
        if root.childNode(withName: "htDDIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTableSawBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTableSawBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDIBees(on root: SCNNode) {
        if root.childNode(withName: "htDDIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTableSawBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDIDew(on root: SCNNode) {
        if root.childNode(withName: "htDDIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTableSawBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTableSawBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTableSawBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDIStone(on root: SCNNode) {
        if root.childNode(withName: "htDDIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTableSawBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDISoil(on root: SCNNode) {
        if root.childNode(withName: "htDDISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTableSawBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDICloth(on root: SCNNode) {
        if root.childNode(withName: "htDDICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTableSawBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDIBase(on root: SCNNode) {
        if root.childNode(withName: "htDDIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTableSawBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTableSawBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTableSawBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
