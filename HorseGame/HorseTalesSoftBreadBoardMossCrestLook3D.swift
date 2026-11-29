import SceneKit
import UIKit

/// Soft HT SoftBreadBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreadBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYeqBlooms(on: root)
        addYeqStems(on: root)
        addYeqLeaves(on: root)
        addYeqBees(on: root)
        addYeqDew(on: root)
        addYeqGrass(on: root)
        addYeqButterfly(on: root)
        addYeqStone(on: root)
        addYeqSoil(on: root)
        addYeqCloth(on: root)
        addYeqBase(on: root)
        addYeqShadow(on: root)
        polishSoftBreadBoardMossCrestMaterials(on: root)
    }

    private static func addYeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreadBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYeqStems(on root: SCNNode) {
        if root.childNode(withName: "htYeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreadBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreadBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYeqBees(on root: SCNNode) {
        if root.childNode(withName: "htYeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreadBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYeqDew(on root: SCNNode) {
        if root.childNode(withName: "htYeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreadBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htYeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreadBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreadBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYeqStone(on root: SCNNode) {
        if root.childNode(withName: "htYeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreadBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htYeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreadBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htYeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreadBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYeqBase(on root: SCNNode) {
        if root.childNode(withName: "htYeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreadBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htYeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYeqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBreadBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreadBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
