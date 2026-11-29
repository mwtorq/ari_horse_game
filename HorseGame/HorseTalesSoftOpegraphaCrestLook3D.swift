import SceneKit
import UIKit

/// Soft HT SoftOpegraphaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOpegraphaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOpeBlooms(on: root)
        addOpeStems(on: root)
        addOpeLeaves(on: root)
        addOpeBees(on: root)
        addOpeDew(on: root)
        addOpeGrass(on: root)
        addOpeButterfly(on: root)
        addOpeStone(on: root)
        addOpeSoil(on: root)
        addOpeCloth(on: root)
        addOpeBase(on: root)
        addOpeShadow(on: root)
        polishSoftOpegraphaCrestMaterials(on: root)
    }

    private static func addOpeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOpeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOpegraphaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpeStems(on root: SCNNode) {
        if root.childNode(withName: "htOpeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOpegraphaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOpeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOpeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOpegraphaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOpeBees(on root: SCNNode) {
        if root.childNode(withName: "htOpeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOpegraphaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpeDew(on root: SCNNode) {
        if root.childNode(withName: "htOpeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOpegraphaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOpeGrass(on root: SCNNode) {
        if root.childNode(withName: "htOpeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOpegraphaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOpeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOpeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOpegraphaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpeStone(on root: SCNNode) {
        if root.childNode(withName: "htOpeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOpegraphaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOpeSoil(on root: SCNNode) {
        if root.childNode(withName: "htOpeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOpegraphaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpeCloth(on root: SCNNode) {
        if root.childNode(withName: "htOpeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOpegraphaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpeBase(on root: SCNNode) {
        if root.childNode(withName: "htOpeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOpegraphaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpeShadow(on root: SCNNode) {
        if root.childNode(withName: "htOpeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpeShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOpegraphaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOpegraphaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
