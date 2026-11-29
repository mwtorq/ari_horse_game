import SceneKit
import UIKit

/// Soft HT SoftStrapHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNZBlooms(on: root)
        addKNZStems(on: root)
        addKNZLeaves(on: root)
        addKNZBees(on: root)
        addKNZDew(on: root)
        addKNZGrass(on: root)
        addKNZButterfly(on: root)
        addKNZStone(on: root)
        addKNZSoil(on: root)
        addKNZCloth(on: root)
        addKNZBase(on: root)
        addKNZShadow(on: root)
        polishSoftStrapHangerMossCrestMaterials(on: root)
    }

    private static func addKNZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNZStems(on root: SCNNode) {
        if root.childNode(withName: "htKNZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNZBees(on root: SCNNode) {
        if root.childNode(withName: "htKNZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNZDew(on root: SCNNode) {
        if root.childNode(withName: "htKNZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNZStone(on root: SCNNode) {
        if root.childNode(withName: "htKNZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNZBase(on root: SCNNode) {
        if root.childNode(withName: "htKNZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
