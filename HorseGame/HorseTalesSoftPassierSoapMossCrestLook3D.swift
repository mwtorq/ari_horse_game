import SceneKit
import UIKit

/// Soft HT SoftPassierSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPassierSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFBBlooms(on: root)
        addFFBStems(on: root)
        addFFBLeaves(on: root)
        addFFBBees(on: root)
        addFFBDew(on: root)
        addFFBGrass(on: root)
        addFFBButterfly(on: root)
        addFFBStone(on: root)
        addFFBSoil(on: root)
        addFFBCloth(on: root)
        addFFBBase(on: root)
        addFFBShadow(on: root)
        polishSoftPassierSoapMossCrestMaterials(on: root)
    }

    private static func addFFBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPassierSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFBStems(on root: SCNNode) {
        if root.childNode(withName: "htFFBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPassierSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPassierSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFBBees(on root: SCNNode) {
        if root.childNode(withName: "htFFBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPassierSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFBDew(on root: SCNNode) {
        if root.childNode(withName: "htFFBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPassierSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPassierSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPassierSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFBStone(on root: SCNNode) {
        if root.childNode(withName: "htFFBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPassierSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPassierSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPassierSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFBBase(on root: SCNNode) {
        if root.childNode(withName: "htFFBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPassierSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPassierSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPassierSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
