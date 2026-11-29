import SceneKit
import UIKit

/// Soft HT SoftBarnDownspoutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnDownspoutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOCBlooms(on: root)
        addGOCStems(on: root)
        addGOCLeaves(on: root)
        addGOCBees(on: root)
        addGOCDew(on: root)
        addGOCGrass(on: root)
        addGOCButterfly(on: root)
        addGOCStone(on: root)
        addGOCSoil(on: root)
        addGOCCloth(on: root)
        addGOCBase(on: root)
        addGOCShadow(on: root)
        polishSoftBarnDownspoutMossCrestMaterials(on: root)
    }

    private static func addGOCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnDownspoutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOCStems(on root: SCNNode) {
        if root.childNode(withName: "htGOCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnDownspoutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnDownspoutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOCBees(on root: SCNNode) {
        if root.childNode(withName: "htGOCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnDownspoutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOCDew(on root: SCNNode) {
        if root.childNode(withName: "htGOCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnDownspoutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnDownspoutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnDownspoutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOCStone(on root: SCNNode) {
        if root.childNode(withName: "htGOCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnDownspoutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnDownspoutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnDownspoutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOCBase(on root: SCNNode) {
        if root.childNode(withName: "htGOCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnDownspoutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnDownspoutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnDownspoutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
