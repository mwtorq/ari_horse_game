import SceneKit
import UIKit

/// Soft HT SoftWashRackSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFGBlooms(on: root)
        addHFGStems(on: root)
        addHFGLeaves(on: root)
        addHFGBees(on: root)
        addHFGDew(on: root)
        addHFGGrass(on: root)
        addHFGButterfly(on: root)
        addHFGStone(on: root)
        addHFGSoil(on: root)
        addHFGCloth(on: root)
        addHFGBase(on: root)
        addHFGShadow(on: root)
        polishSoftWashRackSoapMossCrestMaterials(on: root)
    }

    private static func addHFGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFGStems(on root: SCNNode) {
        if root.childNode(withName: "htHFGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFGBees(on root: SCNNode) {
        if root.childNode(withName: "htHFGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFGDew(on root: SCNNode) {
        if root.childNode(withName: "htHFGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFGStone(on root: SCNNode) {
        if root.childNode(withName: "htHFGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFGBase(on root: SCNNode) {
        if root.childNode(withName: "htHFGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
