import SceneKit
import UIKit

/// Soft HT SoftBroncoFlyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBroncoFlyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGIBlooms(on: root)
        addFGIStems(on: root)
        addFGILeaves(on: root)
        addFGIBees(on: root)
        addFGIDew(on: root)
        addFGIGrass(on: root)
        addFGIButterfly(on: root)
        addFGIStone(on: root)
        addFGISoil(on: root)
        addFGICloth(on: root)
        addFGIBase(on: root)
        addFGIShadow(on: root)
        polishSoftBroncoFlyBarnMossCrestMaterials(on: root)
    }

    private static func addFGIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBroncoFlyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGIStems(on root: SCNNode) {
        if root.childNode(withName: "htFGIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBroncoFlyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBroncoFlyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGIBees(on root: SCNNode) {
        if root.childNode(withName: "htFGIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBroncoFlyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGIDew(on root: SCNNode) {
        if root.childNode(withName: "htFGIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBroncoFlyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBroncoFlyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBroncoFlyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGIStone(on root: SCNNode) {
        if root.childNode(withName: "htFGIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBroncoFlyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGISoil(on root: SCNNode) {
        if root.childNode(withName: "htFGISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBroncoFlyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGICloth(on root: SCNNode) {
        if root.childNode(withName: "htFGICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBroncoFlyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGIBase(on root: SCNNode) {
        if root.childNode(withName: "htFGIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBroncoFlyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBroncoFlyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBroncoFlyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
