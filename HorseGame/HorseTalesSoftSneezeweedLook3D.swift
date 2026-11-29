import SceneKit
import UIKit

/// Soft HT SoftSneezeweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSneezeweedLook3D {

    static func applyAll(on root: SCNNode) {
        addSnzBlooms(on: root)
        addSnzStems(on: root)
        addSnzLeaves(on: root)
        addSnzBees(on: root)
        addSnzDew(on: root)
        addSnzGrass(on: root)
        addSnzButterfly(on: root)
        addSnzStone(on: root)
        addSnzSoil(on: root)
        addSnzCloth(on: root)
        addSnzBase(on: root)
        addSnzShadow(on: root)
        polishSoftSneezeweedMaterials(on: root)
    }

    private static func addSnzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSnzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSneezeweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnzStems(on root: SCNNode) {
        if root.childNode(withName: "htSnzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSneezeweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSnzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSneezeweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSnzBees(on root: SCNNode) {
        if root.childNode(withName: "htSnzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSneezeweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnzDew(on root: SCNNode) {
        if root.childNode(withName: "htSnzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSneezeweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSnzGrass(on root: SCNNode) {
        if root.childNode(withName: "htSnzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSneezeweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSnzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSnzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSneezeweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnzStone(on root: SCNNode) {
        if root.childNode(withName: "htSnzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSneezeweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnzSoil(on root: SCNNode) {
        if root.childNode(withName: "htSnzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSneezeweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnzCloth(on root: SCNNode) {
        if root.childNode(withName: "htSnzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSneezeweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnzBase(on root: SCNNode) {
        if root.childNode(withName: "htSnzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSneezeweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnzShadow(on root: SCNNode) {
        if root.childNode(withName: "htSnzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnzShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSneezeweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSneezeweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
