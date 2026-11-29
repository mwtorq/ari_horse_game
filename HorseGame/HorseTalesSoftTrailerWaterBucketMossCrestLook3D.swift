import SceneKit
import UIKit

/// Soft HT SoftTrailerWaterBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerWaterBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUPBlooms(on: root)
        addFUPStems(on: root)
        addFUPLeaves(on: root)
        addFUPBees(on: root)
        addFUPDew(on: root)
        addFUPGrass(on: root)
        addFUPButterfly(on: root)
        addFUPStone(on: root)
        addFUPSoil(on: root)
        addFUPCloth(on: root)
        addFUPBase(on: root)
        addFUPShadow(on: root)
        polishSoftTrailerWaterBucketMossCrestMaterials(on: root)
    }

    private static func addFUPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerWaterBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUPStems(on root: SCNNode) {
        if root.childNode(withName: "htFUPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerWaterBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerWaterBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUPBees(on root: SCNNode) {
        if root.childNode(withName: "htFUPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerWaterBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUPDew(on root: SCNNode) {
        if root.childNode(withName: "htFUPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerWaterBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerWaterBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerWaterBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUPStone(on root: SCNNode) {
        if root.childNode(withName: "htFUPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerWaterBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerWaterBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerWaterBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUPBase(on root: SCNNode) {
        if root.childNode(withName: "htFUPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerWaterBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerWaterBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerWaterBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
