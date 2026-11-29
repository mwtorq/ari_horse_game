import SceneKit
import UIKit

/// Soft HT SoftOspreyFishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOspreyFishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIwqBlooms(on: root)
        addIwqStems(on: root)
        addIwqLeaves(on: root)
        addIwqBees(on: root)
        addIwqDew(on: root)
        addIwqGrass(on: root)
        addIwqButterfly(on: root)
        addIwqStone(on: root)
        addIwqSoil(on: root)
        addIwqCloth(on: root)
        addIwqBase(on: root)
        addIwqShadow(on: root)
        polishSoftOspreyFishMossCrestMaterials(on: root)
    }

    private static func addIwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOspreyFishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwqStems(on root: SCNNode) {
        if root.childNode(withName: "htIwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOspreyFishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOspreyFishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIwqBees(on root: SCNNode) {
        if root.childNode(withName: "htIwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOspreyFishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwqDew(on root: SCNNode) {
        if root.childNode(withName: "htIwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOspreyFishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htIwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOspreyFishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOspreyFishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwqStone(on root: SCNNode) {
        if root.childNode(withName: "htIwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOspreyFishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htIwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOspreyFishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htIwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOspreyFishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwqBase(on root: SCNNode) {
        if root.childNode(withName: "htIwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOspreyFishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htIwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOspreyFishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOspreyFishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
