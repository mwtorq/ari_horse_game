import SceneKit
import UIKit

/// Soft HT SoftIceHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARIBlooms(on: root)
        addARIStems(on: root)
        addARILeaves(on: root)
        addARIBees(on: root)
        addARIDew(on: root)
        addARIGrass(on: root)
        addARIButterfly(on: root)
        addARIStone(on: root)
        addARISoil(on: root)
        addARICloth(on: root)
        addARIBase(on: root)
        addARIShadow(on: root)
        polishSoftIceHouseMossCrestMaterials(on: root)
    }

    private static func addARIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARIStems(on root: SCNNode) {
        if root.childNode(withName: "htARIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARILeaves(on root: SCNNode) {
        if root.childNode(withName: "htARILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARIBees(on root: SCNNode) {
        if root.childNode(withName: "htARIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARIDew(on root: SCNNode) {
        if root.childNode(withName: "htARIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARIGrass(on root: SCNNode) {
        if root.childNode(withName: "htARIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARIStone(on root: SCNNode) {
        if root.childNode(withName: "htARIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARISoil(on root: SCNNode) {
        if root.childNode(withName: "htARISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIceHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARICloth(on root: SCNNode) {
        if root.childNode(withName: "htARICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIceHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARIBase(on root: SCNNode) {
        if root.childNode(withName: "htARIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIceHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARIShadow(on root: SCNNode) {
        if root.childNode(withName: "htARIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIceHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
