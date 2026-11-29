import SceneKit
import UIKit

/// Soft HT SoftDistributorCapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDistributorCapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCREBlooms(on: root)
        addCREStems(on: root)
        addCRELeaves(on: root)
        addCREBees(on: root)
        addCREDew(on: root)
        addCREGrass(on: root)
        addCREButterfly(on: root)
        addCREStone(on: root)
        addCRESoil(on: root)
        addCRECloth(on: root)
        addCREBase(on: root)
        addCREShadow(on: root)
        polishSoftDistributorCapMossCrestMaterials(on: root)
    }

    private static func addCREBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCREBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCREBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDistributorCapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCREStems(on root: SCNNode) {
        if root.childNode(withName: "htCREStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCREStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDistributorCapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDistributorCapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCREBees(on root: SCNNode) {
        if root.childNode(withName: "htCREBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCREBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDistributorCapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCREDew(on root: SCNNode) {
        if root.childNode(withName: "htCREDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCREDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDistributorCapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCREGrass(on root: SCNNode) {
        if root.childNode(withName: "htCREGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCREGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDistributorCapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCREButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCREButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCREButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDistributorCapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCREStone(on root: SCNNode) {
        if root.childNode(withName: "htCREStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCREStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDistributorCapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRESoil(on root: SCNNode) {
        if root.childNode(withName: "htCRESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDistributorCapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRECloth(on root: SCNNode) {
        if root.childNode(withName: "htCRECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDistributorCapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCREBase(on root: SCNNode) {
        if root.childNode(withName: "htCREBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCREBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDistributorCapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCREShadow(on root: SCNNode) {
        if root.childNode(withName: "htCREShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCREShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDistributorCapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDistributorCapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
