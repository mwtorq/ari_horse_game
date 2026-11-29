import SceneKit
import UIKit

/// Soft HT SoftPaintedLadyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintedLadyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSneBlooms(on: root)
        addSneStems(on: root)
        addSneLeaves(on: root)
        addSneBees(on: root)
        addSneDew(on: root)
        addSneGrass(on: root)
        addSneButterfly(on: root)
        addSneStone(on: root)
        addSneSoil(on: root)
        addSneCloth(on: root)
        addSneBase(on: root)
        addSneShadow(on: root)
        polishSoftPaintedLadyMossCrestMaterials(on: root)
    }

    private static func addSneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintedLadyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSneStems(on root: SCNNode) {
        if root.childNode(withName: "htSneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintedLadyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintedLadyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSneBees(on root: SCNNode) {
        if root.childNode(withName: "htSneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintedLadyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSneDew(on root: SCNNode) {
        if root.childNode(withName: "htSneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintedLadyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSneGrass(on root: SCNNode) {
        if root.childNode(withName: "htSneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintedLadyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintedLadyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSneStone(on root: SCNNode) {
        if root.childNode(withName: "htSneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintedLadyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSneSoil(on root: SCNNode) {
        if root.childNode(withName: "htSneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintedLadyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSneCloth(on root: SCNNode) {
        if root.childNode(withName: "htSneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintedLadyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSneBase(on root: SCNNode) {
        if root.childNode(withName: "htSneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintedLadyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSneShadow(on root: SCNNode) {
        if root.childNode(withName: "htSneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSneShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintedLadyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintedLadyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
