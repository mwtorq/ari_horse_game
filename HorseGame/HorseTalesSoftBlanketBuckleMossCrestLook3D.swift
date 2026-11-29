import SceneKit
import UIKit

/// Soft HT SoftBlanketBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQIBlooms(on: root)
        addHQIStems(on: root)
        addHQILeaves(on: root)
        addHQIBees(on: root)
        addHQIDew(on: root)
        addHQIGrass(on: root)
        addHQIButterfly(on: root)
        addHQIStone(on: root)
        addHQISoil(on: root)
        addHQICloth(on: root)
        addHQIBase(on: root)
        addHQIShadow(on: root)
        polishSoftBlanketBuckleMossCrestMaterials(on: root)
    }

    private static func addHQIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQIStems(on root: SCNNode) {
        if root.childNode(withName: "htHQIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQIBees(on root: SCNNode) {
        if root.childNode(withName: "htHQIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQIDew(on root: SCNNode) {
        if root.childNode(withName: "htHQIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQIStone(on root: SCNNode) {
        if root.childNode(withName: "htHQIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQISoil(on root: SCNNode) {
        if root.childNode(withName: "htHQISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQICloth(on root: SCNNode) {
        if root.childNode(withName: "htHQICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQIBase(on root: SCNNode) {
        if root.childNode(withName: "htHQIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
