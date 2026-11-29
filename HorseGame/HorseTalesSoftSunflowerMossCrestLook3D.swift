import SceneKit
import UIKit

/// Soft HT SoftSunflowerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunflowerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSnjBlooms(on: root)
        addSnjStems(on: root)
        addSnjLeaves(on: root)
        addSnjBees(on: root)
        addSnjDew(on: root)
        addSnjGrass(on: root)
        addSnjButterfly(on: root)
        addSnjStone(on: root)
        addSnjSoil(on: root)
        addSnjCloth(on: root)
        addSnjBase(on: root)
        addSnjShadow(on: root)
        polishSoftSunflowerMossCrestMaterials(on: root)
    }

    private static func addSnjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSnjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunflowerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnjStems(on root: SCNNode) {
        if root.childNode(withName: "htSnjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunflowerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSnjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunflowerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSnjBees(on root: SCNNode) {
        if root.childNode(withName: "htSnjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunflowerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnjDew(on root: SCNNode) {
        if root.childNode(withName: "htSnjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunflowerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSnjGrass(on root: SCNNode) {
        if root.childNode(withName: "htSnjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunflowerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSnjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSnjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunflowerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnjStone(on root: SCNNode) {
        if root.childNode(withName: "htSnjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunflowerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnjSoil(on root: SCNNode) {
        if root.childNode(withName: "htSnjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSunflowerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnjCloth(on root: SCNNode) {
        if root.childNode(withName: "htSnjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSunflowerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnjBase(on root: SCNNode) {
        if root.childNode(withName: "htSnjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSunflowerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnjShadow(on root: SCNNode) {
        if root.childNode(withName: "htSnjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSunflowerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunflowerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
