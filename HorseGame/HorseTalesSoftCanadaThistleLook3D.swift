import SceneKit
import UIKit

/// Soft HT SoftCanadaThistle accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanadaThistleLook3D {

    static func applyAll(on root: SCNNode) {
        addCthBlooms(on: root)
        addCthStems(on: root)
        addCthLeaves(on: root)
        addCthBees(on: root)
        addCthDew(on: root)
        addCthGrass(on: root)
        addCthButterfly(on: root)
        addCthStone(on: root)
        addCthSoil(on: root)
        addCthCloth(on: root)
        addCthBase(on: root)
        addCthShadow(on: root)
        polishSoftCanadaThistleMaterials(on: root)
    }

    private static func addCthBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCthBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanadaThistleBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCthStems(on root: SCNNode) {
        if root.childNode(withName: "htCthStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanadaThistleStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCthLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCthLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanadaThistleLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCthBees(on root: SCNNode) {
        if root.childNode(withName: "htCthBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanadaThistleBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCthDew(on root: SCNNode) {
        if root.childNode(withName: "htCthDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanadaThistleDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCthGrass(on root: SCNNode) {
        if root.childNode(withName: "htCthGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanadaThistleGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCthButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCthButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanadaThistleButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCthStone(on root: SCNNode) {
        if root.childNode(withName: "htCthStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanadaThistleStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCthSoil(on root: SCNNode) {
        if root.childNode(withName: "htCthSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCanadaThistleSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCthCloth(on root: SCNNode) {
        if root.childNode(withName: "htCthCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCanadaThistleCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCthBase(on root: SCNNode) {
        if root.childNode(withName: "htCthBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCanadaThistleBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCthShadow(on root: SCNNode) {
        if root.childNode(withName: "htCthShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCthShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCanadaThistleShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanadaThistleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
