import SceneKit
import UIKit

/// Soft HT SoftAshBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAshBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUkoBlooms(on: root)
        addUkoStems(on: root)
        addUkoLeaves(on: root)
        addUkoBees(on: root)
        addUkoDew(on: root)
        addUkoGrass(on: root)
        addUkoButterfly(on: root)
        addUkoStone(on: root)
        addUkoSoil(on: root)
        addUkoCloth(on: root)
        addUkoBase(on: root)
        addUkoShadow(on: root)
        polishSoftAshBucketMossCrestMaterials(on: root)
    }

    private static func addUkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAshBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkoStems(on root: SCNNode) {
        if root.childNode(withName: "htUkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAshBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAshBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUkoBees(on root: SCNNode) {
        if root.childNode(withName: "htUkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAshBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkoDew(on root: SCNNode) {
        if root.childNode(withName: "htUkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAshBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htUkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAshBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAshBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkoStone(on root: SCNNode) {
        if root.childNode(withName: "htUkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAshBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htUkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAshBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htUkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAshBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkoBase(on root: SCNNode) {
        if root.childNode(withName: "htUkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAshBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htUkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkoShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAshBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAshBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
