import SceneKit
import UIKit

/// Soft HT SoftEyeSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKERBlooms(on: root)
        addKERStems(on: root)
        addKERLeaves(on: root)
        addKERBees(on: root)
        addKERDew(on: root)
        addKERGrass(on: root)
        addKERButterfly(on: root)
        addKERStone(on: root)
        addKERSoil(on: root)
        addKERCloth(on: root)
        addKERBase(on: root)
        addKERShadow(on: root)
        polishSoftEyeSilverBarnMossCrestMaterials(on: root)
    }

    private static func addKERBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKERBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKERStems(on root: SCNNode) {
        if root.childNode(withName: "htKERStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKERLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKERLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKERBees(on root: SCNNode) {
        if root.childNode(withName: "htKERBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKERDew(on root: SCNNode) {
        if root.childNode(withName: "htKERDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKERGrass(on root: SCNNode) {
        if root.childNode(withName: "htKERGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKERButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKERButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKERStone(on root: SCNNode) {
        if root.childNode(withName: "htKERStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKERSoil(on root: SCNNode) {
        if root.childNode(withName: "htKERSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKERCloth(on root: SCNNode) {
        if root.childNode(withName: "htKERCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKERBase(on root: SCNNode) {
        if root.childNode(withName: "htKERBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKERShadow(on root: SCNNode) {
        if root.childNode(withName: "htKERShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKERShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
