import SceneKit
import UIKit

/// Soft HT SoftBoardwalkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoardwalkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCboBlooms(on: root)
        addCboStems(on: root)
        addCboLeaves(on: root)
        addCboBees(on: root)
        addCboDew(on: root)
        addCboGrass(on: root)
        addCboButterfly(on: root)
        addCboStone(on: root)
        addCboSoil(on: root)
        addCboCloth(on: root)
        addCboBase(on: root)
        addCboShadow(on: root)
        polishSoftBoardwalkMossCrestMaterials(on: root)
    }

    private static func addCboBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCboBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoardwalkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCboStems(on root: SCNNode) {
        if root.childNode(withName: "htCboStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoardwalkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCboLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCboLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoardwalkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCboBees(on root: SCNNode) {
        if root.childNode(withName: "htCboBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoardwalkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCboDew(on root: SCNNode) {
        if root.childNode(withName: "htCboDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoardwalkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCboGrass(on root: SCNNode) {
        if root.childNode(withName: "htCboGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoardwalkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCboButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCboButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoardwalkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCboStone(on root: SCNNode) {
        if root.childNode(withName: "htCboStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoardwalkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCboSoil(on root: SCNNode) {
        if root.childNode(withName: "htCboSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoardwalkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCboCloth(on root: SCNNode) {
        if root.childNode(withName: "htCboCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoardwalkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCboBase(on root: SCNNode) {
        if root.childNode(withName: "htCboBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoardwalkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCboShadow(on root: SCNNode) {
        if root.childNode(withName: "htCboShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCboShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoardwalkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoardwalkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
