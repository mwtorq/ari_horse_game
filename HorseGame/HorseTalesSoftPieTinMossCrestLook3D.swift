import SceneKit
import UIKit

/// Soft HT SoftPieTinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPieTinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZeqBlooms(on: root)
        addZeqStems(on: root)
        addZeqLeaves(on: root)
        addZeqBees(on: root)
        addZeqDew(on: root)
        addZeqGrass(on: root)
        addZeqButterfly(on: root)
        addZeqStone(on: root)
        addZeqSoil(on: root)
        addZeqCloth(on: root)
        addZeqBase(on: root)
        addZeqShadow(on: root)
        polishSoftPieTinMossCrestMaterials(on: root)
    }

    private static func addZeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPieTinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZeqStems(on root: SCNNode) {
        if root.childNode(withName: "htZeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPieTinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPieTinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZeqBees(on root: SCNNode) {
        if root.childNode(withName: "htZeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPieTinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZeqDew(on root: SCNNode) {
        if root.childNode(withName: "htZeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPieTinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htZeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPieTinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPieTinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZeqStone(on root: SCNNode) {
        if root.childNode(withName: "htZeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPieTinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htZeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPieTinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htZeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPieTinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZeqBase(on root: SCNNode) {
        if root.childNode(withName: "htZeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPieTinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htZeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZeqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPieTinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPieTinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
