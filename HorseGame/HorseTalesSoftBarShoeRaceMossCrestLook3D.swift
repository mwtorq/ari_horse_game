import SceneKit
import UIKit

/// Soft HT SoftBarShoeRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarShoeRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLJBlooms(on: root)
        addGLJStems(on: root)
        addGLJLeaves(on: root)
        addGLJBees(on: root)
        addGLJDew(on: root)
        addGLJGrass(on: root)
        addGLJButterfly(on: root)
        addGLJStone(on: root)
        addGLJSoil(on: root)
        addGLJCloth(on: root)
        addGLJBase(on: root)
        addGLJShadow(on: root)
        polishSoftBarShoeRaceMossCrestMaterials(on: root)
    }

    private static func addGLJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarShoeRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLJStems(on root: SCNNode) {
        if root.childNode(withName: "htGLJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarShoeRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarShoeRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLJBees(on root: SCNNode) {
        if root.childNode(withName: "htGLJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarShoeRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLJDew(on root: SCNNode) {
        if root.childNode(withName: "htGLJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarShoeRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarShoeRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarShoeRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLJStone(on root: SCNNode) {
        if root.childNode(withName: "htGLJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarShoeRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarShoeRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarShoeRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLJBase(on root: SCNNode) {
        if root.childNode(withName: "htGLJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarShoeRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarShoeRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarShoeRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
