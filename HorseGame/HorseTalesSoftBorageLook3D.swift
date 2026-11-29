import SceneKit
import UIKit

/// Soft HT SoftBorage accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBorageLook3D {

    static func applyAll(on root: SCNNode) {
        addSboBlooms(on: root)
        addSboStems(on: root)
        addSboLeaves(on: root)
        addSboBees(on: root)
        addSboDew(on: root)
        addSboGrass(on: root)
        addSboButterfly(on: root)
        addSboStone(on: root)
        addSboSoil(on: root)
        addSboCloth(on: root)
        addSboBase(on: root)
        addSboShadow(on: root)
        polishSoftBorageMaterials(on: root)
    }

    private static func addSboBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSboBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBorageBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSboStems(on root: SCNNode) {
        if root.childNode(withName: "htSboStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBorageStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSboLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSboLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBorageLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSboBees(on root: SCNNode) {
        if root.childNode(withName: "htSboBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBorageBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSboDew(on root: SCNNode) {
        if root.childNode(withName: "htSboDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBorageDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSboGrass(on root: SCNNode) {
        if root.childNode(withName: "htSboGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBorageGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSboButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSboButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBorageButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSboStone(on root: SCNNode) {
        if root.childNode(withName: "htSboStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBorageStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSboSoil(on root: SCNNode) {
        if root.childNode(withName: "htSboSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBorageSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSboCloth(on root: SCNNode) {
        if root.childNode(withName: "htSboCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBorageCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSboBase(on root: SCNNode) {
        if root.childNode(withName: "htSboBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBorageBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSboShadow(on root: SCNNode) {
        if root.childNode(withName: "htSboShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSboShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBorageShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBorageMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
