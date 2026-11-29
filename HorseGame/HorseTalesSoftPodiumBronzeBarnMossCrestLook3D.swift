import SceneKit
import UIKit

/// Soft HT SoftPodiumBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYSBlooms(on: root)
        addIYSStems(on: root)
        addIYSLeaves(on: root)
        addIYSBees(on: root)
        addIYSDew(on: root)
        addIYSGrass(on: root)
        addIYSButterfly(on: root)
        addIYSStone(on: root)
        addIYSSoil(on: root)
        addIYSCloth(on: root)
        addIYSBase(on: root)
        addIYSShadow(on: root)
        polishSoftPodiumBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addIYSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYSStems(on root: SCNNode) {
        if root.childNode(withName: "htIYSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYSBees(on root: SCNNode) {
        if root.childNode(withName: "htIYSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYSDew(on root: SCNNode) {
        if root.childNode(withName: "htIYSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYSStone(on root: SCNNode) {
        if root.childNode(withName: "htIYSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYSBase(on root: SCNNode) {
        if root.childNode(withName: "htIYSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
